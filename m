From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP environments try to load extensions more than once
Date: Fri, 07 Jan 2022 16:29:16 +0000
Message-ID: <127820.c1007546491@nixpkgs.nixlore.dev>
In-Reply-To: <127820@nixpkgs.nixlore.dev>
References: <127820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127820#issuecomment-1007546491
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because the `xml` extension is built-in to the php base package already. IIRC, it had to be built with the base for pear support to work. The easiest solution should be to just not include it in the extension list at all.
