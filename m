From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Fri, 02 Sep 2022 19:46:33 +0000
Message-ID: <189318.c1235843751@nixpkgs.nixlore.dev>
In-Reply-To: <189318@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#issuecomment-1235843751
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil @roberth here's an idea: we deprecate everything very slowly indeed, but also add a temporary option to be removed together with docbook, eg `documentation.nixos.options.renderFromMD` that defaults to `false` and allows opting in to the fully docbook-less option docs world as soon as the option comes around. the unstabe manual should be built with both values for this option for time being, deprecation notices in the build should count as errors, and differences between the two build should count as errors as well.
