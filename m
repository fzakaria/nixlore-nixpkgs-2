From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad 2021.1 cannot connect to server
Date: Tue, 04 May 2021 07:08:18 +0000
Message-ID: <113589.c831728424@nixpkgs.nixlore.dev>
In-Reply-To: <113589@nixpkgs.nixlore.dev>
References: <113589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113589#issuecomment-831728424
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've found a fix. Setting `networking.firewall.checkReversePath = "loose"` will allow connection. 
@thefloweringash As you were the last one to edit the firewall module, I'm pinging you: Is there a security implication if this module sets reverse path filtering to `loose`?
