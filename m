From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kde: link frameworkintegration to kpackage
Date: Mon, 05 Apr 2021 20:16:43 +0000
Message-ID: <118438.c813624988@nixpkgs.nixlore.dev>
In-Reply-To: <118438@nixpkgs.nixlore.dev>
References: <118438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118438#issuecomment-813624988
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be better to patch the source to fix the hardcoded paths. Qt applications can behave strangely when there are symbolic links on search paths. Do you know what files `frameworkintegration` is looking for at `$out/libexec`, or how it is searching?
