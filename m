From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-ndi does not build
Date: Sun, 05 Mar 2023 15:35:02 +0000
Message-ID: <219578.c1455124517@nixpkgs.nixlore.dev>
In-Reply-To: <219578@nixpkgs.nixlore.dev>
References: <219578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219578#issuecomment-1455124517
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still not seeing the Output NDI filter as in https://streamgeeks.us/wp-content/uploads/2022/02/NDI-Filter-in-OBS-1024x551.png
Seems it's a known issue though https://github.com/Palakis/obs-ndi/issues/774, https://github.com/Palakis/obs-ndi/issues/772
So I tried to build the [obs-ndi 4.11.0-RC](https://github.com/Palakis/obs-ndi/releases/tag/4.11.0-RC) instead as in https://github.com/Zahrun/nixpkgs/commit/c83e307345a417240f85a69dcdee0738be3d7f0f, now the output NDI Filter appears. I can add it to a Source as a Filter, then I can add a NDI Source, I enter the same name, and... it does not show anything
