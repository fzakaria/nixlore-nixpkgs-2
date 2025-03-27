From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpcemu
Date: Thu, 27 Mar 2025 20:41:12 +0000
Message-ID: <212790.c2759427936@nixpkgs.nixlore.dev>
In-Reply-To: <212790@nixpkgs.nixlore.dev>
References: <212790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212790#issuecomment-2759427936
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, it seems that the distribution packaged for "other systems" (i.e. non windows) in rpcemu did not include the poduleroms directory with the hostfs driver. Copy the windows distribution's directory from its zip file into the root of your extracted directory. This is clearly their oversight, not the packager's.

cc @daemonspudguy
