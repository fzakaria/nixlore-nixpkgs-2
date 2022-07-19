From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: All pods crashing with latest version
Date: Tue, 19 Jul 2022 13:47:13 +0000
Message-ID: <181790.c1189076671@nixpkgs.nixlore.dev>
In-Reply-To: <181790@nixpkgs.nixlore.dev>
References: <181790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181790#issuecomment-1189076671
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @euank
> 
> First, thanks for coming to save the day. Your expertise is always appreciated. :-)
> 
> Would you consider some improvement to the k3s testing to avoid this from happening again? Somehow we should be checking for this situation of the cluster not working properly.

If we have network in NixOS tests, maybe using some greps or jq to check pods status, deploy some NGINX pods and check connectivity between pods/services.
