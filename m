From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: build native modules
Date: Wed, 30 Jun 2021 04:22:18 +0000
Message-ID: <124907.c871084582@nixpkgs.nixlore.dev>
In-Reply-To: <124907@nixpkgs.nixlore.dev>
References: <124907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124907#issuecomment-871084582
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is __not__ working for me. I get the error in the Security & Privacy/Search/Message Search menu:

```
Error opening the database: SqlCipherError("Sqlcipher support is missing")
```

Naturally, I clicked `Reset`. Now, when I reopen said settings dialog, I have only the option to press `Enable` und `Message Search`. Clicking it results in a spinner spinning, that's it. If I attempt to search in chats, I get the warning about the desktop app mentioned here https://github.com/vector-im/element-web/issues/17051. For this I completely reset my `$XDG_CONFIG_HOME/Element` folder, e.g. I moved the old folder somewhere else and logged in again.
