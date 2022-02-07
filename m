From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd cannot update its config
Date: Mon, 07 Feb 2022 20:51:14 +0000
Message-ID: <158497.c1031908200@nixpkgs.nixlore.dev>
In-Reply-To: <158497@nixpkgs.nixlore.dev>
References: <158497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158497#issuecomment-1031908200
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we either have config files managed by NixOS (e.g. fwupd) or by the program (NetworkManager). Some programs support multiple config locations that will allow both mutable and declarative configs to be merged.

Mutable configs are not a priority for me personally so someone who cares would need to try to make them work.
