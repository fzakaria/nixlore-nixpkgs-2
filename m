From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tridactyl native messenger does not work.
Date: Tue, 15 Feb 2022 07:25:31 +0000
Message-ID: <160113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160113
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I created a firefox derivation with the following snippet:
```nix
wrapFirefox firefox-esr-unwrapped {
  nixExtensions = [(fetchFirefoxAddon { name = "tridactyl"; url = "..."; sha256 = "..."; })];
  extraNativeMessagingHosts = [ tridactyl-native ];
}
```

However the native messenger does not seem to work, the log says:
```
This extension does not have permission to use native manifest /nix/store/z8wphgjz22divfjkkhb4yqjk0hqsa598-firefox-91.6.0esr/lib/mozilla/native-messaging-hosts/tridactyl.json
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160113
