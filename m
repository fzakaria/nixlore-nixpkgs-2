From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve assertion messages in pipewire
Date: Tue, 05 Jan 2021 22:45:08 +0000
Message-ID: <108528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108528
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Here are the current assertion messages
`PipeWire based PulseAudio server emulation replaces PulseAudio`
`PipeWire based JACK emulation doesn't use the JACK service`

are all simple statement. They don't tell you why the assertion has been triggered and what to do.

I'd prefer
```
services.pipewire: PipeWire based PulseAudio server emulation replaces PulseAudio. Disable `hardware.pulseaudio.enable`
```


```
services.pipewire: PipeWire based JACK emulation doesn't use the JACK service. Disable `services.jack.jackd.enable`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108528
