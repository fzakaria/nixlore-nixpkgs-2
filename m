From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 17 Apr 2024 19:28:25 +0000
Message-ID: <230623.c2062056367@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2062056367
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, that's most likely the best/easiest way to do it. Wazuh does allow more than one `<ossec_config>` tag so whatever the user places in `extraConfig` should safely override.
