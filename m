From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Wed, 01 Mar 2023 10:45:38 +0000
Message-ID: <207766.c1449852024@nixpkgs.nixlore.dev>
In-Reply-To: <207766@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#issuecomment-1449852024
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That probably takes to long to build.

I have tinkered with gclient in the past to make it do shallow clones, which reduced the initial sync time to less than ten minutes with a gigabit downlink.

This would have to be re-packed into a tar.xz though because the output exceeds Hydra size limits otherwise. We had this with qtwebengine in the past.
