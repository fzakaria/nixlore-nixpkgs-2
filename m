From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] concatTextFile: init
Date: Sun, 28 Nov 2021 20:45:44 +0000
Message-ID: <147690.c981149063@nixpkgs.nixlore.dev>
In-Reply-To: <147690@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690#issuecomment-981149063
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth that would make it inconsistent with writeTextFile

Bug for bug compatibility is not a requirement, but implementing correctly it is not feasible now without a huge effort to get the overriding right, so my suggestion can wait and be implemented for all such functions later. It'd be a slightly breaking change because of the potential for up-preferences (`../`) in the file. I'll write an issue.
