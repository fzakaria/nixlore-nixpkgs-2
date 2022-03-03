From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Thu, 03 Mar 2022 21:29:49 +0000
Message-ID: <162548.c1058512340@nixpkgs.nixlore.dev>
In-Reply-To: <162548@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#issuecomment-1058512340
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made the FOD dependant on `name`, and made it inherit `maintainers` and `platforms` from `meta` . Did some small cleanup as well, and added a bit more documentation :)
