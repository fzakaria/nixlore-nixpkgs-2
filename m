From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.fsspec: 2022.10.0 -> 2023.1.0, python310Packages.gcsfs: 2022.10.0 -> 2023.1.0
Date: Fri, 24 Mar 2023 10:25:47 +0000
Message-ID: <221132.c1482575307@nixpkgs.nixlore.dev>
In-Reply-To: <221132@nixpkgs.nixlore.dev>
References: <221132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221132#issuecomment-1482575307
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving in the right direction, most of the broken packages appear broken in master with the exception of webdav4.

Result of `nixpkgs-review pr 221132` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- dvc
- dvc-with-remotes
- intensity-normalization
- python310Packages.caffe
- python310Packages.caffeWithCuda
- python310Packages.imgaug
- python310Packages.intensity-normalization
- python310Packages.mask-rcnn
- python310Packages.pywick
- python310Packages.qiskit
- python310Packages.qiskit-machine-learning
- python310Packages.rl-coach
- python310Packages.rlax
- python310Packages.shap
- python311Packages.pandas-stubs

  30 packages failed to build:

- databricks-sql-cli
- openai-full
- parquet-tools
- python310Packages.apache-beam
- python310Packages.awswrangler
- python310Packages.bsuite
- python310Packages.dalle-mini
- python310Packages.dask-awkward
- python310Packages.dask-image
- python310Packages.databricks-sql-connector
- python310Packages.datashader
- python310Packages.dm-sonnet
- python310Packages.glymur
- python310Packages.ibis-framework
- python310Packages.pandas-stubs
- python310Packages.pims
- python310Packages.runway-python
- python310Packages.spacy-transformers
- python310Packages.spectral-cube
- python310Packages.streamz
- python310Packages.stytra
- python310Packages.sunpy
- python310Packages.tensorflow-datasets
- python310Packages.vqgan-jax
- python310Packages.webdav4
- python311Packages.apache-beam
- python311Packages.awswrangler
- python311Packages.databricks-sql-connector
- python311Packages.ibis-framework
- python311Packages.webdav4

  97 packages built:

- easyocr (python310Packages.easyocr)
- home-assistant-component-tests.environment_canada
- khoj
- larynx-train (python310Packages.larynx-train)
- napari (python310Packages.napari)
- ome_zarr (python310Packages.ome-zarr)
- openai-whisper (python310Packages.openai-whisper)
- python310Packages.adlfs
- python310Packages.aplpy
- python310Packages.autofaiss
- python310Packages.batchgenerators
- python310Packages.boxx
- python310Packages.bpycv
- python310Packages.casa-formats-io
- python310Packages.clifford
- python310Packages.dask
- python310Packages.dask-gateway
- python310Packages.dask-glm
- python310Packages.dask-jobqueue
- python310Packages.dask-ml
- python310Packages.dask-mpi
- python310Packages.dask-yarn
- python310Packages.datafusion
- python310Packages.datasets
- python310Packages.db-dtypes
- python310Packages.devito
- python310Packages.distributed
- python310Packages.dremel3dpy
- python310Packages.dvc-data
- python310Packages.dvc-http
- python310Packages.dvc-objects
- python310Packages.embedding-reader
- python310Packages.env-canada
- python310Packages.evaluate
- python310Packages.fastparquet
- python310Packages.fsspec
- python310Packages.gcsfs
- python310Packages.google-cloud-bigquery
- python310Packages.handout
- python310Packages.image-match
- python310Packages.imagecorruptions
- python310Packages.imageio
- python310Packages.intake
- python310Packages.intake-parquet
- python310Packages.moviepy
- python310Packages.napari-console
- python310Packages.napari-svg
- python310Packages.ocifs
- python310Packages.ossfs
- python310Packages.psd-tools
- python310Packages.pyarrow
- python310Packages.pyathena
- python310Packages.pyfftw
- python310Packages.pytorch-lightning
- python310Packages.pyvista
- python310Packages.recordlinkage
- python310Packages.s3fs
- python310Packages.scikitimage
- python310Packages.scmrepo
- python310Packages.sentence-transformers
- python310Packages.sfepy
- python310Packages.slicedimage
- python310Packages.sparse
- python310Packages.stanza
- python310Packages.stumpy
- python310Packages.test-tube
- python310Packages.tifffile
- python310Packages.tokenizers
- python310Packages.trainer
- python310Packages.transformers
- python310Packages.zcs
- python311Packages.adlfs
- python311Packages.autofaiss
- python311Packages.datafusion
- python311Packages.datasets
- python311Packages.db-dtypes
- python311Packages.dvc-data
- python311Packages.dvc-http
- python311Packages.dvc-objects
- python311Packages.embedding-reader
- python311Packages.evaluate
- python311Packages.fsspec
- python311Packages.gcsfs
- python311Packages.google-cloud-bigquery
- python311Packages.ocifs
- python311Packages.ossfs
- python311Packages.pyarrow
- python311Packages.pyathena
- python311Packages.recordlinkage
- python311Packages.s3fs
- python311Packages.scmrepo
- python311Packages.tokenizers
- python311Packages.transformers
- streamlit
- tartube
- tartube-yt-dlp
- tts
