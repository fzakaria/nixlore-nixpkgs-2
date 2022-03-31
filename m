From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/basic-eval.yml: try to parallelize
Date: Thu, 31 Mar 2022 20:46:02 +0000
Message-ID: <166599.c1085091264@nixpkgs.nixlore.dev>
In-Reply-To: <166599@nixpkgs.nixlore.dev>
References: <166599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166599#issuecomment-1085091264
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very, very strongly against the complexity being added for the parallel jobs. If we only running this manually who cares it it takes a few extra minutes. I'd much rather that this remain as simple as possible.
