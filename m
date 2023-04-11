From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dinoscore: init at 0.4.0
Date: Tue, 11 Apr 2023 15:23:55 +0000
Message-ID: <223416.c1503605975@nixpkgs.nixlore.dev>
In-Reply-To: <223416@nixpkgs.nixlore.dev>
References: <223416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223416#issuecomment-1503605975
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it works now. I grepped for PYTHONPATH and found a lot of ways of how to set it, but among the results was `totem` which is a Gtk application too and it uses `wrapPrefixVariables = [ "PYTHONPATH" ];` which also worked for me.
