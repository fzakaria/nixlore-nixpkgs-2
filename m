From: "sjdwhiting" <sjdwhiting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Tue, 09 Apr 2024 19:50:41 +0000
Message-ID: <230623.c2045944777@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2045944777
X-GitHub-Login: sjdwhiting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there is a need to call make install. I think we can just move everything as needed to the correct directories in the nix store and setup symlinks where needed. For example. /var/ossec/ can be sym linked to the nix store entry. 

Wazuh has some notes here on manual install and they make no mention of running make install https://github.com/wazuh/wazuh/blob/master/INSTALL
