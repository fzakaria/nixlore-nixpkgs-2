From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Wed, 22 Mar 2023 00:22:24 +0000
Message-ID: <206495.c1478757070@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1478757070
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@norpol here's the `LC_ALL=C strace -f -s1024 .bambu-studio-wrapped 2&> ~/bambu-studio-playbin-strace.txt`

[bambu-studio-playbin-strace.txt.gz](https://github.com/NixOS/nixpkgs/files/11035089/bambu-studio-playbin-strace.txt.gz)

When I run the wrapper, it paints the following...  perhaps it can't find gstreamer or the network plugin.
![Screenshot_20230321_202022](https://user-images.githubusercontent.com/4991612/226770740-4735e321-9d71-4518-acda-659527dece4a.png)
