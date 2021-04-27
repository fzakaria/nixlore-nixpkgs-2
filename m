From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libminc: hdf5 -> hdf5_1_10
Date: Tue, 27 Apr 2021 19:18:15 +0000
Message-ID: <119572.c827854736@nixpkgs.nixlore.dev>
In-Reply-To: <119572@nixpkgs.nixlore.dev>
References: <119572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119572#issuecomment-827854736
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bcdarwin any thoughts on if this would work with hdf5 v1.10.6? ``pythonPackages.tables`` is broken with v1.10.7 (the current version), so I was proposing in #119258 to revert ``hdf5_1_10`` to v1.10.6, because ``libminc`` && ``pythonPackages.tables`` seem to be the only packages using ``hdf5_1_10``.
