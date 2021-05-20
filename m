From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.kubernetes does not allow other runtimes than docker
Date: Thu, 20 May 2021 07:56:02 +0000
Message-ID: <114247.c844828684@nixpkgs.nixlore.dev>
In-Reply-To: <114247@nixpkgs.nixlore.dev>
References: <114247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114247#issuecomment-844828684
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Isn't a NixOS-module for CRI-O the only thing missing  then?~ Since the latest changes to the Kubernetes module, it _is_ in fact possible to configure custom runtimes.

I believe this issue should be closed or at least the title should change, in case we wanna repurpose the issue for implementing CRI-o support. :)
