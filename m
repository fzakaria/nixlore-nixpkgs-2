From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with wireshark package
Date: Sat, 06 May 2023 21:08:09 +0000
Message-ID: <227512.c1537223698@nixpkgs.nixlore.dev>
In-Reply-To: <227512@nixpkgs.nixlore.dev>
References: <227512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227512#issuecomment-1537223698
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should not remove `programs.wireshark.enable = true`, you should keep it and replace `environment.systemPackages = [ pkgs.wireshark ]` with `programs.wireshark.package = pkgs.wireshark`.
