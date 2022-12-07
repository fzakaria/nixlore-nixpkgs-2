From: "binarydigitz01" <binarydigitz01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airshipper: 0.7.0 -> 0.10.0
Date: Wed, 07 Dec 2022 20:00:31 +0000
Message-ID: <204725.c1341517931@nixpkgs.nixlore.dev>
In-Reply-To: <204725@nixpkgs.nixlore.dev>
References: <204725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204725#issuecomment-1341517931
X-GitHub-Login: binarydigitz01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well now i don't get an error, but for some reason the veloren installation still fails. But there are no errors, here are the logs:
```❯ ./result/bin/airshipper 
2022-12-07T19:58:09.377356Z  INFO airshipper::logger: Setup terminal and file logging. path="/home/binarydigitz01/.local/share/airshipper" file="airshipper.log"
2022-12-07T19:58:09.377401Z  INFO airshipper::cli: Visit https://book.veloren.net/ for an FAQ and Troubleshooting
2022-12-07T19:58:09.606396Z  WARN wgpu_hal::gles::egl: Re-initializing Gles context due to Wayland window    
2022-12-07T19:58:09.633612Z  WARN wgpu_hal::gles::adapter: Detected skylake derivative running on mesa i915. Clears to srgb textures will use manual shader clears.    
2022-12-07T19:58:09.640556Z  WARN wgpu_hal::gles::egl: Re-initializing Gles context due to Wayland window    
2022-12-07T19:58:11.287903Z ERROR airshipper::error: Error while performing network operations. => error sending request for url (https://veloren.net/rss.xml): connection error: unexpected end of file
2022-12-07T19:58:11.287904Z ERROR airshipper::error: Error while performing network operations. => error sending request for url (https://veloren.net/community-showcase/rss.xml): connection error: unexpected end of file
2022-12-07T19:58:11.288490Z ERROR airshipper::gui::rss_feed: Failed to fetch RSS feed e=NetworkError
2022-12-07T19:58:11.288537Z ERROR airshipper::gui::rss_feed: Failed to fetch RSS feed e=NetworkError
2022-12-07T19:59:23.817393Z  INFO airshipper::io::fs: Unzipping to "/home/binarydigitz01/.local/share/airshipper/profiles/default"
2022-12-07T19:59:30.431286Z  INFO airshipper::nix: Patching voxygen and server CLI executable files for NixOS
2022-12-07T19:59:30.431300Z  INFO airshipper::nix: Executing "/nix/store/sivchbyrb2pmlzvai5kq27aa95zr75c6-patch" on directory "/home/binarydigitz01/.local/share/airshipper/profiles/default"
```
