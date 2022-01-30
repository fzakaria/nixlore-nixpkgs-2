From: "danilevy1212" <danilevy1212@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.6 -> 0.6.17
Date: Sun, 30 Jan 2022 19:06:37 +0000
Message-ID: <157251.c1025208690@nixpkgs.nixlore.dev>
In-Reply-To: <157251@nixpkgs.nixlore.dev>
References: <157251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157251#issuecomment-1025208690
X-GitHub-Login: danilevy1212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jakobneufeld! I was recently using this package, but I can't get it to work, it opens just fine but it never reproduces any music I select. I addition, I can get it to change the directory to download music in:

Error when trying to play a song:
```shell
      main › renderer › Error while searching  for The Caretaker All you are going to want to do is get back there on Youtube
      main › renderer › Error: Error parsing info: Unexpected token ) in JSON at position 0
    at t.getBasicInfo (file:///nix/store/a1r7x3mf10dffvz4cy87lgvixfvbgab3-nuclear-v0.6.6-extracted/resources/app.asar/dist/1.renderer.js:2240:278393)
    at async Map.getOrSet (file:///nix/store/a1r7x3mf10dffvz4cy87lgvixfvbgab3-nuclear-v0.6.6-extracted/resources/app.asar/dist/1.renderer.js:2240:262532)
    at async t.getInfo (file:///nix/store/a1r7x3mf10dffvz4cy87lgvixfvbgab3-nuclear-v0.6.6-extracted/resources/app.asar/dist/1.renderer.js:2240:280578)
    at async Map.getOrSet (file:///nix/store/a1r7x3mf10dffvz4cy87lgvixfvbgab3-nuclear-v0.6.6-extracted/resources/app.asar/dist/1.renderer.js:2240:262532)
```

Error when opening the file browser:
```
(nuclear:2): GLib-GIO-ERROR **: 11:05:34.566: No GSettings schemas are installed on the system
```

Was wondering  if you had encountered these issues? I used your package recipe too but it's the same problem.
