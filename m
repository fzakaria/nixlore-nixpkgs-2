From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Sun, 10 Jan 2021 14:18:01 +0000
Message-ID: <101229.c757483582@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-757483582
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Qt 5.14 is EOL and will be removed. Packages should be migrated to 5.15, however, its not supported with the current SDK

macOS build uses Qt 5.12 which is a LTS release (supported until December 2021)

However, it is still a good idea to enable Qt 5.15 (which is also a LTS release) on macOS by bumping SDK version.
