From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: use install for creating repo
Date: Tue, 26 Sep 2023 21:17:50 +0000
Message-ID: <222767.c1736314816@nixpkgs.nixlore.dev>
In-Reply-To: <222767@nixpkgs.nixlore.dev>
References: <222767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222767#issuecomment-1736314816
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

># This does little more than tmpfiles, but we can't use tmpfiles because it doesn't seem to support newlines in paths

Do we need/want to support newlines in paths? (We're talking about the paths to borg repos only, right?)
