From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: add color option
Date: Sun, 10 Jul 2022 20:57:09 +0000
Message-ID: <180555.c1179798071@nixpkgs.nixlore.dev>
In-Reply-To: <180555@nixpkgs.nixlore.dev>
References: <180555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180555#issuecomment-1179798071
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gtk-update-icon-cache $theme` should be outside of the `if`.

You can use `lib.optionalString` instead of `if`
