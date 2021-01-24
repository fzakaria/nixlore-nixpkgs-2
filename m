From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: add zstd support
Date: Sun, 24 Jan 2021 21:11:26 +0000
Message-ID: <110713.c766432874@nixpkgs.nixlore.dev>
In-Reply-To: <110713@nixpkgs.nixlore.dev>
References: <110713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110713#issuecomment-766432874
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the errors seem related.

The lattice error:

```
error: --- Error --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
builder for '/nix/store/61gpchjl3pmnkgx82dnbpl64s1c8g76h-diamond_3_10-base_x64-111-2-x86_64-linux.rpm.drv' failed with exit code 1; last 10 log lines:
  ***
  Unfortunately, we cannot download file diamond_3_10-base_x64-111-2-x86_64-linux.rpm automatically.
  Please go to http://www.latticesemi.com/view_document?document_id=52180 to download it yourself, and add it to the Nix store
  using either
    nix-store --add-fixed sha256 diamond_3_10-base_x64-111-2-x86_64-linux.rpm
  or
    nix-prefetch-url --type sha256 file:///path/to/diamond_3_10-base_x64-111-2-x86_64-linux.rpm
  
  ***
  ```
  
  The Aliza error:
  
  ```
  builder for '/nix/store/ajqx4pqkhaqskfmpv4lyav2zf9psjs3c-aliza.rpm.drv' failed with exit code 1; last 7 log lines:
  
  trying https://drive.google.com/uc?export=download&id=1nggavPhY_633T-AW9PdkcAgbWtzv3QKG
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 
  error: cannot download aliza.rpm from any mirror
  ```
