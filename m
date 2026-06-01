From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Mon, 01 Jun 2026 22:59:56 +0000
Message-ID: <230623.c4597168805@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-4597168805
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheRealGramdalf I will attempt at working on this during my free time and hopefully be able to land something functional in Nixpkgs, it will not be perfect at all for sure, my MVP would be having Wazuh Server deployed and the agent installed on a NixOS machine (as a systemd service) and have the agent funnel logs to the Wazuh Server.

Has anyone reached to Wazuh's maintainers on maybe upstream PRs to facilitate the packaging efforts, I'm sure we're going to need to have patches to merge this as something functional @Sesota @nealfennimore @V3ntus
