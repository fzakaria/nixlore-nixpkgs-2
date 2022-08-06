From: "Nukiloco" <Nukiloco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing NixOS with the Live CD to VirtualBox freezes
Date: Sat, 06 Aug 2022 14:52:21 +0000
Message-ID: <185422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185422
X-GitHub-Login: Nukiloco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing NixOS using any of the ISO files, aka the plasma, gnome, or minimal isos. The installation will always freeze at ``unpacking the NixOS/Nixpkgs sources...`` or on ``setting up /etc...``

My host machine is Windows 10 with Hyper-V enabled.
Note all my other linux vms I have with VirtualBox work 100% completely fine expect the NixOS live cd.

### Steps To Reproduce
Setting up the VirtualBox VM:
![ed9r5Vc1Ok](https://user-images.githubusercontent.com/16618467/183253750-924ea509-0f9d-4693-a3ff-c9c8e62b0df6.png)
![RVfrAB0KSa](https://user-images.githubusercontent.com/16618467/183253757-ab3e4593-120a-47d8-9915-8c12fbbd2c2a.png)
![3UO2J9tjy0](https://user-images.githubusercontent.com/16618467/183253783-65fc08cb-fa97-4e7f-8add-84a2c73b65d8.png)
![T9ZvA6aOf3](https://user-images.githubusercontent.com/16618467/183253797-63d11da4-7b02-4fcb-b96c-f0390e622c31.png)

### Expected behavior
I expect the OS to boot up.

### Screenshots
![rjuEoUwXme](https://user-images.githubusercontent.com/16618467/183253898-c23ab4bb-5186-483b-9209-7751c1849023.png)
![udQUSCm7Es](https://user-images.githubusercontent.com/16618467/183253908-af56e005-d6c9-4e3b-b89f-db280cfed1dc.png)
![pF4bwZJqgB](https://user-images.githubusercontent.com/16618467/183253914-331b675b-1ba7-44ce-a24b-88196797ec2c.png)

### Additional context
I tried out ``copytoram`` and ``debug`` options as well from the normal install though both of those produce the same results.

### Notify maintainers

@ericson2314
@infinisil
@qyliss
@roberth

### Metadata
Can't get the meta data since this is a live CD and the live CD doesn't finish installing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185422
