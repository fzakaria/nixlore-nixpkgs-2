From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil: 0.9.9 -> 1.0.0
Date: Sat, 06 Feb 2021 13:13:09 +0000
Message-ID: <112117.c774475712@nixpkgs.nixlore.dev>
In-Reply-To: <112117@nixpkgs.nixlore.dev>
References: <112117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112117#issuecomment-774475712
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update will break clightd due to a change in libddcutil. This has been fixed in https://github.com/FedeDP/Clightd/commit/a52a2888e3798c572dad359a017cb0d40e7c5fb7 but hasn't been released, yet (patch can't be applied cleanly on the current version). 

@eadwu: should we wait to merge this? There's not much in this update so I guess it could wait.
