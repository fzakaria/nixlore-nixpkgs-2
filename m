From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] remove many unused input, add many pythonImportsCheck, others cleanups
Date: Tue, 16 Feb 2021 19:08:07 +0000
Message-ID: <113265.r591538396@nixpkgs.nixlore.dev>
In-Reply-To: <113265@nixpkgs.nixlore.dev>
References: <113265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113265#pullrequestreview-591538396
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
16 packages marked as broken and skipped:
python37Packages.dask-xgboost python37Packages.dftfit python37Packages.pymatgen-lammps python38Packages.dask-xgboost python38Packages.dftfit python38Packages.pymatgen-lammps python39Packages.dask-xgboost python39Packages.dftfit python39Packages.mask-rcnn python39Packages.pymatgen-lammps python39Packages.qiskit python39Packages.qiskit-aer python39Packages.qiskit-aqua python39Packages.qiskit-ignis python39Packages.skorch python39Packages.torchgpipe

14 packages failed to build:
python37Packages.intake python37Packages.lammps-cython python37Packages.skorch python38Packages.clifford python38Packages.intake python38Packages.lammps-cython python38Packages.skorch python39Packages.clifford python39Packages.datashader python39Packages.intake python39Packages.lammps-cython python39Packages.qiskit-ibmq-provider python39Packages.qiskit-terra python39Packages.stumpy
```

The qiskit failures would be fixed by #112625.
