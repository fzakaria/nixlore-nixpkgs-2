From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add buildPlatformCanExecuteHostPlatform
Date: Fri, 17 Mar 2023 15:23:22 +0000
Message-ID: <220435.c1474007948@nixpkgs.nixlore.dev>
In-Reply-To: <220435@nixpkgs.nixlore.dev>
References: <220435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220435#issuecomment-1474007948
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as with the `isCross` situation, there are three and not two platforms involved – it is entirely conceivable that `stdenv.buildPlatform.canExecute stdenv.targetPlatform` is used somewhere. Just seems odd to shorten it when it is not really necessary and we have an established pattern already.
