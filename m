From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manual: Attrset examples do not render correctly, showing as JSON instead
Date: Mon, 26 Oct 2020 16:33:04 +0000
Message-ID: <101525.c716669021@nixpkgs.nixlore.dev>
In-Reply-To: <101525@nixpkgs.nixlore.dev>
References: <101525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101525#issuecomment-716669021
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes sense but can you tell if the value is an attributes set?
Because it can't be applied to a general Nix value: think of functions or deeply nested structures.
