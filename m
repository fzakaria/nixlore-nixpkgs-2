From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdal: 3.2.2 -> 3.3.1
Date: Fri, 06 Aug 2021 21:26:26 +0000
Message-ID: <132852.c894526938@nixpkgs.nixlore.dev>
In-Reply-To: <132852@nixpkgs.nixlore.dev>
References: <132852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132852#issuecomment-894526938
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes the build of `python3Packages.fiona` to fail its tests with among other errors:

```
fiona.errors.DriverError: Driver GTM is considered for removal in GDAL 3.5. You are invited to convert any dataset in that format to another more common one .If you need this driver in future GDAL versions, create a ticket at https://github.com/OSGeo/gdal (look first for an existing one first) to explain how critical it is for you (but the GDAL project may still remove it), and to enable it now, set the GDAL_ENABLE_DEPRECATED_DRIVER_GTM configuration option / environment variable to YES
```

Not a deprecation mechanism I'm used to seeing...
