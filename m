From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Sun, 09 Jan 2022 19:56:55 +0000
Message-ID: <152273.c1008363340@nixpkgs.nixlore.dev>
In-Reply-To: <152273@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#issuecomment-1008363340
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > $ ./result/bin/audacity
> > ./result/bin/audacity: error while loading shared libraries: lib-uuid.so: cannot open shared object file: No such file or directory
> > ```
> 
> For that I'd look at the output of `ldd ./result/bin/audacity`

```
	lib-uuid.so => not found
	lib-screen-geometry.so => not found
	lib-project-rate.so => not found
	lib-ffmpeg-support.so => not found
	lib-theme.so => not found
	lib-audio-devices.so => not found
	lib-project.so => not found
	lib-registries.so => not found
	lib-xml.so => not found
	lib-string-utils.so => not found
	lib-math.so => not found
	lib-files.so => not found
	lib-exceptions.so => not found
	lib-preferences.so => not found
	lib-utility.so => not found
	lib-components.so => not found
	lib-basic-ui.so => not found
	lib-strings.so => not found
```
