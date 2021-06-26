From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: Allow having custom /opt in the FHS environment
Date: Sat, 26 Jun 2021 21:09:34 +0000
Message-ID: <128126.c869062057@nixpkgs.nixlore.dev>
In-Reply-To: <128126@nixpkgs.nixlore.dev>
References: <128126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128126#issuecomment-869062057
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most new packages should be using the bubblewrap version, which I believe `buildFHSUserEnv` now points to. This is the `buildFHSUserChroot` helper.
