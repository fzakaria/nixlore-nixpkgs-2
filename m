From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swt:_4.5=E2=86=92_4.33?=
Date: Mon, 07 Oct 2024 07:30:46 +0000
Message-ID: <219771.c2396138325@nixpkgs.nixlore.dev>
In-Reply-To: <219771@nixpkgs.nixlore.dev>
References: <219771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219771#issuecomment-2396138325
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to investigate why we don't update swt, I all of a sudden found this old attempt: 

- https://github.com/NixOS/nixpkgs/pull/75609 

I managed to update it also today, and it wasn't so hard. However, I wasn't sure if the `swt.jar` file and the shared objects are actually functional after the update, so I wanted to see if a the dependent packages work with the new swt. Apparently, some packages that seem to depend on swt don't really use or need it, and some other packages don't actually launch with or without the update, so I marked them as broken, and even tuxguitar is now updated and works with the new swt :tada:. All changes are available here:

- https://github.com/NixOS/nixpkgs/pull/347022
