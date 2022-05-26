From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remove unfree HDCP blob from arm-trusted-firmware, closes #148890
Date: Thu, 26 May 2022 02:17:12 +0000
Message-ID: <158310.c1138072233@nixpkgs.nixlore.dev>
In-Reply-To: <158310@nixpkgs.nixlore.dev>
References: <158310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158310#issuecomment-1138072233
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this affect only RK3399 builds? Currently this affects all arm-trusted-firmware flavours, even if the blob is not in use.

Furthermore, I **don't know** if it really makes it unfree, given the binary is in the repository and *assumedly* must be released on the same terms as the project is. Though IANAL, so I do not know if there's some magic property of this particular license that means it can't apply to binaries.
