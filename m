From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: 54 -> 55
Date: Thu, 13 Apr 2023 10:03:19 +0000
Message-ID: <225571.c1506694913@nixpkgs.nixlore.dev>
In-Reply-To: <225571@nixpkgs.nixlore.dev>
References: <225571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225571#issuecomment-1506694913
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde I don't understand why you expect me to do this.
The current script in the `postPatch` phase is also patching the script/code that needs to be used in `buildPhase` and `testPhase`, why do you expect me to move it after `patchPhase`
