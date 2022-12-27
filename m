From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rigsofrods: 0.4.7.0 -> 2022.12
Date: Tue, 27 Dec 2022 18:15:54 +0000
Message-ID: <198487.c1366087396@nixpkgs.nixlore.dev>
In-Reply-To: <198487@nixpkgs.nixlore.dev>
References: <198487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198487#issuecomment-1366087396
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

274f4725f1a builds for me but won't run:

```
Loading library /nix/store/xq99gd3dm0a0am3zq02s5390hhy98jf3-ogre-1.11.6/lib/OGRE/Plugin_OctreeSceneManager
Installing plugin: Octree Scene Manager
Plugin successfully installed
Loading library /nix/store/xq99gd3dm0a0am3zq02s5390hhy98jf3-ogre-1.11.6/lib/OGRE/Plugin_CgProgramManager
Loading library /nix/store/xq99gd3dm0a0am3zq02s5390hhy98jf3-ogre-1.11.6/lib/OGRE/libCaelum.so
InvalidParametersException: Option named Fixed Pipeline Enabled does not exist. in GLNativeSupport::setConfigOption at /build/source/RenderSystems/GLSupport/src/OgreGLRenderSystemCommon.cpp (line 224)


FATAL ERROR: An internal error occured in Rigs of Rods.

Technical details below:

InvalidParametersException: Option named Fixed Pipeline Enabled does not exist. in GLNativeSupport::setConfigOption at /build/source/RenderSystems/GLSupport/src/OgreGLRenderSystemCommon.cpp (line 224)
```

(Intel graphics on Sway/Wayland)
