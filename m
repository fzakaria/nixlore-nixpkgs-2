From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rigsofrods: 0.4.7.0 -> 2022.12
Date: Tue, 27 Dec 2022 22:07:07 +0000
Message-ID: <198487.c1366204089@nixpkgs.nixlore.dev>
In-Reply-To: <198487@nixpkgs.nixlore.dev>
References: <198487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198487#issuecomment-1366204089
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Right, I removed the directory. That changed the error:

```
Added resource location '/nix/store/l3z1bv6bqzk3zhdgx6s7wc01ylqs8vi1-rigsofrods-2022.04/share/rigsofrods/content/simple2-terrain.zip' of type 'Zip' to resource group 'Temp'
[RoR|CacheSystem] Preparing to add file '0.000000'
done generating file cache!
[RoR|CacheSystem] Preparing to add file '0.000000'
done generating file cache!
Destroying resource group Temp
Unloading resource group Temp
Finished unloading resource group Temp
[RoR|CacheSystem] Preparing to add file '0.000000'
[RoR|CacheSystem] Preparing to add file '0.000000'
[RoR|CacheSystem] Preparing to add file '0.000000'
[RoR|CacheSystem] Preparing to add file '0.000000'
[RoR|CacheSystem] Preparing to add file '0.000000'
[RoR|CacheSystem] Preparing to add file '0.000000'
[RoR|ModCache] Searching for duplicates ...
[RoR|ModCache] File 'mods.cache' written OK
[RoR|ModCache] Cache loaded
Destroying resource group Content
Unloading resource group Content
Finished unloading resource group Content
FileNotFoundException: Cannot locate resource accept.png in resource group FlagsRG. in ResourceGroupManager::openResource at /build/source/OgreMain/src/OgreResourceGroupManager.cpp (line 704)


FATAL ERROR: An internal error occured in Rigs of Rods.

Technical details below:

FileNotFoundException: Cannot locate resource accept.png in resource group FlagsRG. in ResourceGroupManager::openResource at /build/source/OgreMain/src/OgreResourceGroupManager.cpp (line 704)
```
