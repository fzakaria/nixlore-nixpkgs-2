From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: Explain how to link to options in the manual
Date: Fri, 04 Dec 2020 17:15:52 +0000
Message-ID: <102246.c738903675@nixpkgs.nixlore.dev>
In-Reply-To: <102246@nixpkgs.nixlore.dev>
References: <102246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102246#issuecomment-738903675
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot figure out how [NixOS/rfcs#72](https://github.com/NixOS/rfcs/pull/72) would affect or improve this.
> 
> In the [example](https://nixpkgs-manual-sphinx-markedown-example.netlify.app/configuration/x-windows.xml.html#touchpads) from there, the `services.xserver.libinput.enable` from the code listing links to the NixOS option correctly, but I don't know how they do it or where the sources for that are.
> 
> Can you tell me @mboes?

I found the link to the sources https://github.com/NixOS/rfcs/pull/72#issuecomment-738901308. As mentioned there, only a single file was markdown, the rest was actually the result of a docbook to restructuredtext conversion. Restructuredtext has a lot more metadata.
