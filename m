From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol: use gitlab source, clean up
Date: Tue, 19 Oct 2021 18:02:26 +0000
Message-ID: <142236.c946969527@nixpkgs.nixlore.dev>
In-Reply-To: <142236@nixpkgs.nixlore.dev>
References: <142236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142236#issuecomment-946969527
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why change the source?

gitlab has a interface which makes it easier to look at the code, `fetchFromGitLab` is also slightly more readable than a long `fetchurl`
