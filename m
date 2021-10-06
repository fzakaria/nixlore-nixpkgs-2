From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Wed, 06 Oct 2021 16:48:47 +0000
Message-ID: <140701.c936669020@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-936669020
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have implemented hashsum checking, and ensured it will always exit with a non-zero code when something went wrong.

As a demo, I have converted gitlab, hedgedoc and element-desktop to fetchYarnDeps.
