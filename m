From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snippetpixie: 1.5.2 -> 1.5.3
Date: Thu, 26 Aug 2021 01:10:54 +0000
Message-ID: <135650.c905982182@nixpkgs.nixlore.dev>
In-Reply-To: <135650@nixpkgs.nixlore.dev>
References: <135650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135650#issuecomment-905982182
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how did it work for you?

@davidak I tested this with elementary-files and epiphany. The abbreviation I used is `google\`` for `https://www.google.com/`. I was running this in nixpkgs-review shell.

For Search & Paste window, if you need the shortcut, you will need to add snippetpixie to `environment.systemPackages`. The `Ctrl + \`` shortcut is actually calling `com.github.bytepixie.snippetpixie --search-and-paste` command. You can find this in your switchboard keyboard settings.
