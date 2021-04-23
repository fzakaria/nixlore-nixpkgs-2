From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban cannot find ipset binary
Date: Fri, 23 Apr 2021 23:01:27 +0000
Message-ID: <120338.c825983992@nixpkgs.nixlore.dev>
In-Reply-To: <120338@nixpkgs.nixlore.dev>
References: <120338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120338#issuecomment-825983992
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what would be a good way to solve this for the next person? there's two things we could think of:

 1. add ipset to path when using iptables as the firewall backend (like sshguard does)
 2. extend firewallPackage to firewallPackages and let people who want ipset add it there

second one sounds cleaner, not least because using nftables already requires changing firewallPackage. that would require deprecating firewallPackage though, and i don't feel qualified to do that
