From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: reorder and fix VK_ICD_FILENAMES
Date: Tue, 19 Apr 2022 01:55:58 +0000
Message-ID: <126435.c1101916306@nixpkgs.nixlore.dev>
In-Reply-To: <126435@nixpkgs.nixlore.dev>
References: <126435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126435#issuecomment-1101916306
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been fixed with use of `XDG_DATA_DIRS` providing `/run/opengl-driver/share` as a default.
