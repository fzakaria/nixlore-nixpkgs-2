From: "bigmat18" <bigmat18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Mon, 30 Jun 2025 11:31:25 +0000
Message-ID: <232458.c3018803695@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-3018803695
X-GitHub-Login: bigmat18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone, sorry for the inconvenience but I have encountered a problem similar to @mcwitt regarding the crash of nsys-ui when opening a report file. These are my [minidump](https://drive.google.com/file/d/1ytHopb7bj-DgDUrukjD2H7Ic3MO_g58P/view?usp=sharing) and [txt](https://drive.google.com/file/d/1pWGp76MKYGVToZ6Qo1LQDan4RzLTgeB_/view?usp=sharing) files. 

Additionally, by opening nsys-ui with `strace -o test.txt -f nsys-ui`, I am able to get the following error [report](https://drive.google.com/file/d/18IoOn8LDX5lHon1vUBpj7RP_nMVjgBDR/view?usp=sharing).


I have CUDA version: 12.8. 
Thank you for your help!
