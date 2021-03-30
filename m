From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.30.6 -> 2.32.0
Date: Tue, 30 Mar 2021 13:18:03 +0000
Message-ID: <117991.c810231691@nixpkgs.nixlore.dev>
In-Reply-To: <117991@nixpkgs.nixlore.dev>
References: <117991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117991#issuecomment-810231691
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, this breaks a geary test.

```
ok 59 /js/Composer.PageStateTest/html_to_text_with_blacklist
WKError: Is false, expected true
Composer.PageStateTest/edit_context_font: This call should not be reached
not ok 60 /js/Composer.PageStateTest/edit_context_font
Bail out!
```

Opened an issue at https://gitlab.gnome.org/GNOME/geary/-/issues/1180.
