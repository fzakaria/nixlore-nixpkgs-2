From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config needs to use acpilight for the Framework Laptop
Date: Tue, 31 Oct 2023 23:25:50 +0000
Message-ID: <171093.c1788170010@nixpkgs.nixlore.dev>
In-Reply-To: <171093@nixpkgs.nixlore.dev>
References: <171093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171093#issuecomment-1788170010
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, thank you. I am also the author of the acpilight lines in that module. however, I do think that since this is a topic that nixos-generate-config has a specific opinion on for other hardware, it should generate a correct configuration on this device rather than requiring the user to use external tooling.
