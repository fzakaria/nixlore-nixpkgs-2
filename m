From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compression support missing from GDAL GeoTIFF driver
Date: Fri, 07 Jul 2023 07:58:42 +0000
Message-ID: <238882.c1624954919@nixpkgs.nixlore.dev>
In-Reply-To: <238882@nixpkgs.nixlore.dev>
References: <238882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238882#issuecomment-1624954919
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> HI @imincik do you see it compiled in for the Geotiff driver? That Victor needs it.
> 
> ```
> 'COMPRESS' in osgeo.gdal.GetDriverByName("GTiff").GetMetadata()['DMD_CREATIONOPTIONLIST']
> ```

No, I don't see LERC compression available for GTiff driver, but I see it present for mrf (as I said above). I don't have any idea why.
