From: "j-jeurissen" <j-jeurissen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman cannot be downloaded from nixpkgs.
Date: Sat, 10 Feb 2024 12:13:52 +0000
Message-ID: <259147.c1936992188@nixpkgs.nixlore.dev>
In-Reply-To: <259147@nixpkgs.nixlore.dev>
References: <259147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259147#issuecomment-1936992188
X-GitHub-Login: j-jeurissen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: builder for '/nix/store/vacray94h4sxd7jl4nanj92105hgswx2-postman-10.18.6.zip.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://dl.pstmn.io/download/version/10.18.6/osx_arm64
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download postman-10.18.6.zip from any mirror
       For full logs, run 'nix log /nix/store/vacray94h4sxd7jl4nanj92105hgswx2-postman-10.18.6.zip.drv'.
