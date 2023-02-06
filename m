From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto-multiple-choice seems broken
Date: Mon, 06 Feb 2023 12:16:04 +0000
Message-ID: <214724.c1418989115@nixpkgs.nixlore.dev>
In-Reply-To: <214724@nixpkgs.nixlore.dev>
References: <214724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214724#issuecomment-1418989115
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, there is, it contains a subdirectory (modules) which is empty.

Deleting it makes auto-multiple-choice work as expected.
