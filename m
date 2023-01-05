From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] nixos/manual: convert module chapters to markdown
Date: Thu, 05 Jan 2023 03:08:16 +0000
Message-ID: <208983.rc1062074728@nixpkgs.nixlore.dev>
In-Reply-To: <208983.rc1061977770@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev> <208983.rc1061977770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983#discussion_r1062074728
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/default.xml b/nixos/modules/i18n/input-method/default.xml
> @@ -60,8 +60,8 @@
> 
>  <programlisting>

Yeah, there is a lot of questions. There is actually a third one – detecting whether the code block is a NixOS module. I mainly wanted to add the language attribute to solve that one, since the presence of options unambiguously makes it a nixos module.

We can always resolve the other questions later (I was thinking using jsNix in the browser.)
