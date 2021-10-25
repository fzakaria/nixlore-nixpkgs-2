From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google compute engine fails to run google-startup-scripts.service
Date: Mon, 25 Oct 2021 09:44:53 +0000
Message-ID: <142581.c950732490@nixpkgs.nixlore.dev>
In-Reply-To: <142581@nixpkgs.nixlore.dev>
References: <142581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142581#issuecomment-950732490
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the guest features are now handled by the google guest agent. https://github.com/GoogleCloudPlatform/guest-agent#features

We need to update that module to use the agent instead of the legacy python scripts. WIP there: https://github.com/NinjaTrappeur/nixpkgs/tree/nin/gce-fix
