From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.yaml does not generate the well known YAML although JSON is a subset of YAML
Date: Fri, 13 Aug 2021 20:00:15 +0000
Message-ID: <133802.c898690244@nixpkgs.nixlore.dev>
In-Reply-To: <133802@nixpkgs.nixlore.dev>
References: <133802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133802#issuecomment-898690244
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But some software like `espanso` doesn't support this.

It doesn't work at all and people are not using this function to generate YAML files in package definitions.

In this case of the superset they can just use the JSON generate function.
