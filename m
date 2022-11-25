From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: future dxvk `setup_dxvk.sh` script removal
Date: Fri, 25 Nov 2022 22:37:14 +0000
Message-ID: <202865.c1327917443@nixpkgs.nixlore.dev>
In-Reply-To: <202865@nixpkgs.nixlore.dev>
References: <202865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202865#issuecomment-1327917443
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up. The DLLs are already available via a `bin` output, but this will break anyone’s set up that relies on `setup_dxvk.sh`. A short term solution would be to vendor the script. Longer term, it would be ideal if there were a way to declaratively create and manage a Wine prefix.
