From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.8.1 -> 3.8.2
Date: Mon, 25 Apr 2022 18:18:51 +0000
Message-ID: <168515.c1108891868@nixpkgs.nixlore.dev>
In-Reply-To: <168515@nixpkgs.nixlore.dev>
References: <168515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168515#issuecomment-1108891868
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @superherointj thanks :) I've made those changes.

Did you add `mainProgram = "helm";` to meta?

IMO, `stdenv.isLinux` is more precise. Shorter also.
