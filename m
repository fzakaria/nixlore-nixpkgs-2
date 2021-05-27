From: "sekunho" <sekunho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tensorflow 2.4 depends on h5py 2.10 but is packaged with h5py 3.2
Date: Thu, 27 May 2021 15:49:52 +0000
Message-ID: <124599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124599
X-GitHub-Login: sekunho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
h5py 3 is incompatible with tensorflow 2.4 (see [here](https://github.com/tensorflow/tensorflow/issues/44467)).

**To Reproduce**
Steps to reproduce the behavior:
1. Load model
2. Run script
3. Encounter error
```
# Error when loading model
model_config = json.loads(model_config.decode('utf-8'))
AttributeError: 'str' object has no attribute 'decode'
```
**Expected behavior**
It's supposed to be packaged with h5py 2.10 to avoid the bug.

**Notify maintainers**

@jyp @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124599
