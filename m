From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] haskellPackages: update stackage and hackage
Date: Wed, 22 Dec 2021 12:09:56 +0000
Message-ID: <151578.c999529625@nixpkgs.nixlore.dev>
In-Reply-To: <151578@nixpkgs.nixlore.dev>
References: <151578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151578#issuecomment-999529625
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth `hercules-ci-api-agent`'s test suite checks the serialization of a JSON object whose key ordering is not stable between versions of `unordered-containers`: <https://hydra.nixos.org/build/161970111/nixlog/1>

We can skip the test for now quite easily by adding `--skip "/hercules-ci-api/Hercules.API.Agent.Evaluate.EvaluateEvent.DerivationInfo/DerivationInfo/ToJSON/encodes v2 correctly/"` to `testFlags` if that sounds good to you.
